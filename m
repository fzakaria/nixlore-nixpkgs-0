From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add option to load yaml configurations for automations, scripts, and scenes generated from the UI
Date: Sun, 31 May 2026 17:51:41 +0000
Message-ID: <446543.r4397323681@nixpkgs.nixlore.dev>
In-Reply-To: <446543@nixpkgs.nixlore.dev>
References: <446543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446543#pullrequestreview-4397323681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be enough to add
```nix
{
  "automation ui" = "!include automations.yaml";
  "scene ui" = "!include scenes.yaml";
  "script ui" = "!include scripts.yaml";
}
```
to `config`? That's what I use so other people in the household can add automations etc.
