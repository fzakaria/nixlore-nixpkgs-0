From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NeoChat uses still old ratched library
Date: Sat, 21 Mar 2026 09:08:23 +0000
Message-ID: <501884.c4102911848@nixpkgs.nixlore.dev>
In-Reply-To: <501884@nixpkgs.nixlore.dev>
References: <501884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501884#issuecomment-4102911848
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working exactly as intended. Neochat is using libolm and can't be built with vodozemac, so it gets the insecure warning.
