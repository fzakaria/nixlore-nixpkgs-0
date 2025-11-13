From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeated Evaluation Warnings for Some Derivations on Stable Channel
Date: Thu, 13 Nov 2025 21:24:55 +0000
Message-ID: <461093.c3529770573@nixpkgs.nixlore.dev>
In-Reply-To: <461093@nixpkgs.nixlore.dev>
References: <461093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461093#issuecomment-3529770573
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> I don't know why did you close the issue.

The command is working as designed and nixpkgs cannot do anything about it.
The post gives you alternatives to `nix-env`, but you're free to continue using `nix-env`, no one is stopping you.


> So why don't you just go here: https://nix.dev/manual/nix/2.32/command-ref/nix-env/install ...and state that this command is wrong or should be removed?

This is the wrong repo for that discussion. https://github.com/NixOS/nix is the correct repo. https://github.com/NixOS/nix/issues/501 and https://github.com/NixOS/nix/issues/3049 already covers this though - `nix profile` is going to be the actual command that gets improvements from now on, and has far better performance and behaviour (though this is currently behind an experimental feature flag).
