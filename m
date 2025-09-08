From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Mon, 08 Sep 2025 17:00:08 +0000
Message-ID: <433122.c3267171238@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3267171238
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, could we introduce a separate attribute that results in `separateDebugInfo = true` and `cmakeBuildType = "RelWithDebInfo";` (or whichever other attributes need to be set for the build system)?

For the `cmakeBuildType` attribute, it could be achieved with `cmakeDefinitions.CMAKE_BUILD_TYPE` when `cmakeDefinitions` becomes a thing.
