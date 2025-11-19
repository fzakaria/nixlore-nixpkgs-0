From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: reduce dependencies
Date: Wed, 19 Nov 2025 01:42:40 +0000
Message-ID: <462455.c3550212665@nixpkgs.nixlore.dev>
In-Reply-To: <462455@nixpkgs.nixlore.dev>
References: <462455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462455#issuecomment-3550212665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I deployed this to my instance and could not see a difference in installed packages

There can't be one. This only touches `nativeCheckInputs`.
