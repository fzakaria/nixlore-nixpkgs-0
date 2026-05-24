From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:44:41 +0000
Message-ID: <523246.c4528004087@nixpkgs.nixlore.dev>
In-Reply-To: <523246@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#issuecomment-4528004087
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for the help @drupol! I've gone ahead and polished the PR based on your latest suggestions.

I simplified the platform selection logic to use the standard Nix system strings directly, which definitely makes the code much cleaner. I also moved the `versionCheckHook` to `nativeInstallCheckInputs` where it belongs and renamed the binary to `antigravity-cli` (keeping the `agy` symlink) to avoid clashing with the existing `antigravity` GUI package. Lastly, I've updated the update script to stay in sync with these changes.

Really appreciate the patience while I get the hang of all the Nixpkgs conventions!
