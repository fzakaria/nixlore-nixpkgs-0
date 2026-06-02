From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:26:47 +0000
Message-ID: <487046.r4411753543@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#pullrequestreview-4411753543
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this review was assisted by deepseek-v4-pro (while the above was human only) as I'm not a bash magician and I've seen some annoying to debug issues coming from core bash scripts (mostly from `set -u` which this script doesn't specifically set, but if it's coming from somewhere else I think this could break in a few places).
