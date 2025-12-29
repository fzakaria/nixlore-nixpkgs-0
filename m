From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 29 Dec 2025 20:52:22 +0000
Message-ID: <446307.c3697521415@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3697521415
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There used to exist an `crowdsec.enrollKeyFile` option. It got removed even before this PR. Any idea as to how that behavior can be replicated with this PR ?

May I ask what it did? I don't have that in mind. I could try to add it as well. I think I'll make this PR as draft again then until the following two things are also cleaned up:

- [x] Use `DynamicUser`? Is it possible?
- [x] Clean up the `serviceConfig` opitons
- [x] ~~Add back `enrollKeyFile` option (see https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3697404645)?~~ There is `crowdsec.settings.console.tokenFile`
- [x] Fix permissions of config and state directories.
