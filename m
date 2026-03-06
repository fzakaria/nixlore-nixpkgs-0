From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Fri, 06 Mar 2026 07:46:58 +0000
Message-ID: <497015.c4010138534@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4010138534
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed follow-up commit `f68e82e6b` to normalize `${stateDir}/ui` permissions in `ExecStartPre` so LiteLLM can reliably perform UI route restructuring when copied assets have read-only mode bits.
