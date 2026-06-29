From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:47:27 +0000
Message-ID: <487711.r4593867781@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#pullrequestreview-4593867781
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have left some change requests because the renaming job was only half done. It was left in a broken state where even the hook called the old name.
If you want to have your PR properly reviewed, leave it in a working state....

Also, this PR mentions MacOS/darwin 0 times. Packaging electron apps on MacOS is very different currently.
There are very few packages that actually use a wrapper electron around the .asar, most of them just use the copied electron, and thus need 0 workarounds.

Not sure what should be done about it.

I will probably have more things to say, but please, fix the state of this PR, at least the renaming.

(Also, I think that `wrapElectronAppHook` is better than `wrapElectronHook`, but let's roll with `wrapElectronHook` for now...)
