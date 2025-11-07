From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Fri, 07 Nov 2025 20:50:53 +0000
Message-ID: <458599.c3504892050@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3504892050
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is true. That C file is a blob of SKI combinators, which aren't very auditable. I'm working on a patch to the derivation to bootstrap that C file using Hugs

When you mention bootstrapping via hugs, I assume you mean bootstrapping GHC though? That would be great!
