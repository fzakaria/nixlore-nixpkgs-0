From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: 10.4.4 -> 10.5.0
Date: Tue, 14 Oct 2025 07:08:28 +0000
Message-ID: <451733.c3400408913@nixpkgs.nixlore.dev>
In-Reply-To: <451733@nixpkgs.nixlore.dev>
References: <451733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451733#issuecomment-3400408913
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem might be that they ran the tests on Darwin with the sandbox enabled.
Last I checked, the tests worked on Darwin without the sandbox. Enabling the sandbox on Darwin is generally not recommended AFAIK and causes many build failures.
