From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 10:33:49 +0000
Message-ID: <479368.c3759344718@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3759344718
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karol-broda did the Hytale devs give any response about disabling the self updater?

Also, would you mind if I push some of the suggested changes above like fixing the update script after the `buildFHSEnv` refactor, allow overriding source, etc?

@liquidnya I think we should leave the `fetchzip` call as it is now and instead check upstream's hash during update as you suggested previously.
