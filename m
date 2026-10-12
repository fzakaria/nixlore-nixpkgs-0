From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 10.5p1 -> 10.6p1
Date: Mon, 12 Oct 2026 01:59:14 +0000
Message-ID: <570987.c6116401119@nixpkgs.nixlore.dev>
In-Reply-To: <570987@nixpkgs.nixlore.dev>
References: <570987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570987#issuecomment-6116401119
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The client makes the final choice from the hostkey algorithms that the server offers according to the clients list which is ordered by preference with: `programs.ssh.hostKeyAlgorithms`.

And the server can restrict which hostkey algorithm gets chosen by the client to verify the server by only offering algorithms it wants the client to be able use with `services.openssh.settings.HostKeyAlgorithms` and `services.openssh.hostKeys`.
