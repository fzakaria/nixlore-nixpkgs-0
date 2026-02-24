From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 16:27:07 +0000
Message-ID: <493629.c3953283680@nixpkgs.nixlore.dev>
In-Reply-To: <493629@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#issuecomment-3953283680
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this PR. I intended to align the Nixpkgs derivation with the official upstream behavior and the troubleshooting recommendations from the developers. As stated in the linked issue (see [this specific comment](https://github.com/google-gemini/gemini-cli/issues/15553#issuecomment-3839805004)), the gemini-cli explicitly expects the agy binary to interface correctly with the Antigravity IDE.

For future reviews, I would kindly suggest a more thorough check of the provided issue links, as the information regarding the agy requirement is clearly documented there.

However, since the preference here is to prioritize individual shell PATH configurations over a standardized, out-of-the-box system environment in Nixpkgs, I will respect that stance and maintain this fix in my local overlay. This PR will remain as a reference for other NixOS users facing the same integration failure.
