From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: 4.4.7.28397 -> 5.2.0.31950
Date: Sat, 04 Oct 2025 08:35:17 +0000
Message-ID: <435513.c3368026543@nixpkgs.nixlore.dev>
In-Reply-To: <435513@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513#issuecomment-3368026543
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello
thank you for your package
btw, your package have same problem as, I assume, the original one
to mount smb drives you NEED to [patch the mount script](https://forum.scootersoftware.com/forum/beyond-compare-4-discussion/linux-aa/89152-accessing-smb-share-from-kde-not-a-member-of-the-fuse-group)
https://github.com/user-attachments/assets/60a58404-40a8-43d8-addf-7eb42eb6cc82

I added python3 with pygobject3 package, patched script and added wrapGAppsHook3, gobject-introspection to nativeBuildInputs
I can commit these changes if it is the right solution

the only downside that I have in my solution - it opens GTK popup when trying to add smb share (while KDE one knows my password in this share)
https://github.com/user-attachments/assets/b562bd26-b468-452b-a955-031bac6e3bae

this fix should also applied to bcompare4

P.S. maybe it worth to name this package as bcompare5 instead of bcompare?
