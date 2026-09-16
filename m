From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 02:54:49 +0000
Message-ID: <553446.c5691348174@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5691348174
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm happy to test something like that. I'm surprised this wouldn't show up for anyone that is running stc under run0 after this PR was merged though: it seems like having startSession = true would cause the runtime dir to exist for everyone and therefore cause the same behavior I'm seeing. I'm probably missing something.
