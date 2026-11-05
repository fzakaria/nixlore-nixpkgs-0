From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Thu, 05 Nov 2026 08:02:39 +0000
Message-ID: <583290.c6652911129@nixpkgs.nixlore.dev>
In-Reply-To: <583290@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290#issuecomment-6652911129
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @attilaolah IMO pulling in torch and transformers for a test of scripts we don't ship isn't worth it. What do you think?

Fair point, the Torch build can easily add an hour of compile time. Should I just disable the newly added floating point test?
