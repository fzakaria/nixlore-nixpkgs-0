From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: get supported systems from the target branch
Date: Thu, 26 Feb 2026 13:24:32 +0000
Message-ID: <493997.c3966617973@nixpkgs.nixlore.dev>
In-Reply-To: <493997@nixpkgs.nixlore.dev>
References: <493997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493997#issuecomment-3966617973
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn’t that why we have the logic to explicitly compute `targetSha`? I fetch the file explicitly with the API, rather than using it from any checkout.
