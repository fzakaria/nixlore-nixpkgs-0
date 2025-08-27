From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langfuse: add missing opentelemetry dependencies
Date: Wed, 27 Aug 2025 10:35:03 +0000
Message-ID: <437465.c3227660492@nixpkgs.nixlore.dev>
In-Reply-To: <437465@nixpkgs.nixlore.dev>
References: <437465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437465#issuecomment-3227660492
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

open-webui build failure is caused by `pinecone-client` missing `pinecone-plugin-assistant` dependency, to be fixed by #437499
