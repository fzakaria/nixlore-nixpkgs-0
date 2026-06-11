From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Thu, 11 Jun 2026 17:19:14 +0000
Message-ID: <526149.c4683134415@nixpkgs.nixlore.dev>
In-Reply-To: <526149@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149#issuecomment-4683134415
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, also, please keep the PR template intact next time 😅

> `togl --version` → togl `0.5.0`

Fun fact: you could use `versionCheckHook` to verify that the version outputted by the built program matches the `version` in the derivation. But that's never really a requirement, just a nicety that catches bugs/mistakes sometimes as a sanity check...
