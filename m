From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 18:35:22 +0000
Message-ID: <436020.c3229320598@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3229320598
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher 

> Can we please coordinate these changes a bit better? This is far from the first time I've had to pin nixpkgs because of a minor build improvement to the emacs derivation.

Thanks for the reminder and sorry for the inconvenience. I have kept and will keep emacs-overlay in mind when changing Emacs in Nixpkgs.

I did notice that this would break emacs-overlay after the merge.  But I do not have enough time recently for a fix.

@normalcea  Could you PR a fix in Nixpkgs?  The issue of this PR is that it should not touch `srcRepo`.  It should only change the default value of `srcRepo` from `true` to `false`.

@philiptaron 

I agree with emilazy's quote in general but I do not think that quote applies here because active maintainers of emacs-overlay (adisbladis and myself) are maintainers of Emacs in Nixpkgs.  We know both parts. We want to keep emacs-overlay free of breakage due to changes of Emacs in Nixpkgs (though I fail sometimes 😅).

---

BTW, I do find the "quick" merge a bit surprising.  I said that I wanted to (have another look and) do some tests when I have more time in my [preliminary review][1].  Then before I found time to do so, this PR was merged.

To be clear, I do not think this surprise is others' fault.  I think it is my fault of not using GitHub's "Request changes" review type to express my intention more clearly.  (So I posted a "Request changes" review in another similar [PR][2] right after the merge of this PR.)

[1]: https://github.com/NixOS/nixpkgs/pull/436020#pullrequestreview-3149508012
[2]: https://github.com/NixOS/nixpkgs/pull/435964#pullrequestreview-3156122889
