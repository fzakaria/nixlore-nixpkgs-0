From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: pin electron to electron_39 to fix plugin loading
Date: Mon, 04 May 2026 08:25:45 +0000
Message-ID: <515504.r4218458941@nixpkgs.nixlore.dev>
In-Reply-To: <515504@nixpkgs.nixlore.dev>
References: <515504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515504#pullrequestreview-4218458941
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 39 is EOL tomorrow

https://endoflife.date/electron

Edit: I see you're already aware of this from the issue comment. It's not obvious to me what Electron version the nightly version is on, but if that supports a secure version of Electron, temporarily updating the package to an `unstable` version would be preferable over keeping an insecure dependency IMHO. Feel free to dismiss this review if you prefer sticking to Electron 39.
