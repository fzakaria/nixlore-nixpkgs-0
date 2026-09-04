From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: 249 -> 262
Date: Fri, 04 Sep 2026 08:12:28 +0000
Message-ID: <559567.r5110702992@nixpkgs.nixlore.dev>
In-Reply-To: <559567@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567#pullrequestreview-5110702992
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- my models list is empty with this change. I don't see any errors when building / switching to my config and sudo systemctl status llama-swap.service shows no error either. If I set `validateConfigFile = false` I get my models back
- llama-swap bumped to 253 about an hour ago. It now requires `buildGo127Module`

updated hashses for 253:

`hash = "sha256-ScD16a10vnVnKhEgCHQP8SuBIBqr82XsWr+luvznImM=";`
`vendorHash = "sha256-QIZOduNzikWiVf58BrtW1LPKMAhKeU4jvovSDblzqbE=";`
