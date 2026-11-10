From: "newworldba" <newworldba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voiceio: init at 1.17.2
Date: Tue, 10 Nov 2026 16:40:29 +0000
Message-ID: <585022.c6773200177@nixpkgs.nixlore.dev>
In-Reply-To: <585022@nixpkgs.nixlore.dev>
References: <585022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585022#issuecomment-6773200177
X-GitHub-Login: newworldba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed into a single commit (`a0346f9c`) as requested, and replaced the `lib.fakeHash` placeholder with the real source hash:

```
hash = "sha256-JaxgES628uAggK3/LQ10R479bgYOkoby7oMCfqTsYhQ=";
```

computed from the `v1.17.2` archive (`fetchFromGitHub` semantics: NAR hash of the stripped source tree). Nothing else changed in `pkgs/by-name/vo/voiceio/package.nix`.
