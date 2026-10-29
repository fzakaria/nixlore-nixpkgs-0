From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.98 -> 1.0.105
Date: Thu, 29 Oct 2026 11:21:39 +0000
Message-ID: <580161.c6495280257@nixpkgs.nixlore.dev>
In-Reply-To: <580161@nixpkgs.nixlore.dev>
References: <580161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580161#issuecomment-6495280257
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone wants to play around with adding `/voice` / onnxruntime support, there's already an onnxruntime library in Nixpkgs, but not (currently) an onnxruntime-genai package. With zero testing or review, I have a branch at https://github.com/me-and/nixpkgs/tree/onnxruntime-genai starting that work. I'm not currently planning on doing any further work on that branch, but anyone else is free to use it as a starting point if they want.
