From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Add renewal fail config option
Date: Tue, 18 Aug 2026 22:01:49 +0000
Message-ID: <553704.r4966148852@nixpkgs.nixlore.dev>
In-Reply-To: <553704@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704#pullrequestreview-4966148852
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general question: Why do you want to configure this? The default of 15 minutes should be sufficient for almost all use cases. We have a general aversion to adding more configuration freedom in case we need to switch ACME clients in the future and thus have to change the module in ways that won't support some options.
