From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sat, 11 Apr 2026 00:55:25 +0000
Message-ID: <494583.c4227524224@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4227524224
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry i'm a bit of out of the loop, but was fuse updated to be fuse 3 here ?
> or is it in another PR or not planned for now ?

Currently we're still at fuse 2.
If there's a reason why we definitely should update to fuse 3 before the NixOS 26.05 merge window, please let us know.

---

In that vein, I think everything is ready for the big merge \o/
If you have anything that we should still address before merging, please leave a comment or review.
If you have anything to be addressed after merging this I don't mind you commenting here, but please make it clear that whatever you want addressed is not a merge blocker so we don't accidentally get stalled on that.

---

> If you need me to click Merge, let me know!

I'd say with 54h until the end of the merge window[^window] we can let this sit until tomorrow just in case anything is raised, after that, feel free to merge away at your leisure.

[^window]: I just realised I've been referring to the *Release Critical Packages* window, however despite Ceph being a big package caught up in quite a bit of infrastructure (mainly due to *librados* used by *qemu* tho) I don't think it really counts as such. Still happy to hit that deadline rather than the one two weeks later, given how difficult issues can be to fix in this area. Sorry if I worried anyone needlessly due to assuming the early deadline!

---

And once more, thanks to everyone.
