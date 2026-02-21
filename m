From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: revert moving CXXFLAGS into env for structuredAttrs
Date: Sat, 21 Feb 2026 11:43:30 +0000
Message-ID: <492697.c3938655512@nixpkgs.nixlore.dev>
In-Reply-To: <492697@nixpkgs.nixlore.dev>
References: <492697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492697#issuecomment-3938655512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh i found the mistake, i was overriding freeswitch in my own config and i set an `env.NIX_CFLAGS_COMPILE` which overrode all other env flags. sorry
