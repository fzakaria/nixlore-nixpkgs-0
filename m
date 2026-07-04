From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add secretValues option
Date: Sat, 04 Jul 2026 15:27:51 +0000
Message-ID: <538189.c4882767116@nixpkgs.nixlore.dev>
In-Reply-To: <538189@nixpkgs.nixlore.dev>
References: <538189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538189#issuecomment-4882767116
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good already. From an ergonomics perspective, I think it would be even better to have a direct mapping of config keys to paths (i.e `secrets.misc.api_key = "/run/secrets/sabnzbd-api-key";`
