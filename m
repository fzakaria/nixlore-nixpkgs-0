From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.systemair: 1.0.23 -> 1.0.25
Date: Tue, 14 Jul 2026 03:44:59 +0000
Message-ID: <516752.c4965190937@nixpkgs.nixlore.dev>
In-Reply-To: <516752@nixpkgs.nixlore.dev>
References: <516752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516752#issuecomment-4965190937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uvNikita Do you know if this custom component still works? Afaict it imports modules that are not in dependencies: https://github.com/AN3Orik/systemair/pull/54
Also, it would be nice to add `pytestCheckHook` to `nativeCheckInputs`.
