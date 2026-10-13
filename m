From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: always use c++20
Date: Tue, 13 Oct 2026 06:57:33 +0000
Message-ID: <500088.c6140106765@nixpkgs.nixlore.dev>
In-Reply-To: <500088@nixpkgs.nixlore.dev>
References: <500088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500088#issuecomment-6140106765
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my mind on this one. But instead of removing the `cxxStandard` option entirely, I propose to change the default to `"20"`. See #573511.
