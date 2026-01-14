From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cgit: nixos-rebuild throwing error: expected a Boolean but found null: null
Date: Wed, 14 Jan 2026 16:32:51 +0000
Message-ID: <478320.c3750427634@nixpkgs.nixlore.dev>
In-Reply-To: <478320@nixpkgs.nixlore.dev>
References: <478320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478320#issuecomment-3750427634
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for these test cases! #480081 passes all of them, with the only difference being that for the 2nd it now says:

>  error: The option `services.cgit."example.com".gitHttpBackend.checkExportOkFiles' was accessed but has no value defined. Try setting the option.

which I think is fine and preferable to having the option nullable to enable the custom error message for that. I think when users encounter "try setting that option" they'll consult the documentation for it anyway.
