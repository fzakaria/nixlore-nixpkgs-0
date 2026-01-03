From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Sat, 03 Jan 2026 21:02:42 +0000
Message-ID: <475201.c3707354647@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3707354647
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @OulipianSummer Can you also check this, if the Drupal build is OK for you ?

@drupol 

Taking a look at this-- my biggest concern is the modification of the `composerNoScripts` and `composerNoPlugins` keys. I'll try to do a quick build off of this branch and see how it goes.
