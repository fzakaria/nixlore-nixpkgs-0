From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Tue, 01 Sep 2026 03:57:32 +0000
Message-ID: <553100.c5488671275@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5488671275
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an assertion preventing empty attribute sets from being used in the config. This should notify users that there is an issue while allowing the filter logic to remain functional, since empty attribute sets are only exposed once the `null` value is removed. 

This could still be improved to show offending locations, but I have implemented it as a simple check for now.
