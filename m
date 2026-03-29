From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Sun, 29 Mar 2026 16:31:22 +0000
Message-ID: <504348.c4150504432@nixpkgs.nixlore.dev>
In-Reply-To: <504348@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#issuecomment-4150504432
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the doc doesn't like the fact that the default value for an option depends on the value of an other option.  It seemed like a sane way to do things to me, but apparently this is not possible.  Should I just revert the default value to a static path, or is there a way to do what I intended to do?
