From: "vorburger" <vorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gemini-cli: A system error occurred: uv_os_get_passwd returned ENOENT
Date: Thu, 11 Sep 2025 22:46:19 +0000
Message-ID: <442213.c3282862022@nixpkgs.nixlore.dev>
In-Reply-To: <442213@nixpkgs.nixlore.dev>
References: <442213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442213#issuecomment-3282862022
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oups, I'm actually seeing this even with `npx https://github.com/google-gemini/gemini-cli`, so this is not a Nix packaging issue, but an upstream. Digging around, I've found https://github.com/google-gemini/gemini-cli/issues/6146.

Sorry for the noise!
