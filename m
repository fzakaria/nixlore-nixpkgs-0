From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Sun, 07 Dec 2025 10:25:13 +0000
Message-ID: <466504.c3621893718@nixpkgs.nixlore.dev>
In-Reply-To: <466504@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#issuecomment-3621893718
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the nixos test failed for some unrelated reasons. I'm writing a test for this, and I can confirm the client can see the sink of the server, so there should be no issues. I'm still polishing this test and will submit it later.
