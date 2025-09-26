From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lasuite-meet: change default LIVEKIT_API_URL to https
Date: Fri, 26 Sep 2025 20:14:49 +0000
Message-ID: <429649.c3340358852@nixpkgs.nixlore.dev>
In-Reply-To: <429649@nixpkgs.nixlore.dev>
References: <429649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429649#issuecomment-3340358852
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for contributing.

I think this is a non trivial change because it will suppose that the server will use HTTPS by default, which is not supposed in the `services.nginx` when enabling `enableNginx`.
Shouldn't we maybe create an option `useSSL` to set this option or just adding a hint in the description of the `LIVEKIT_API_URL` option?

When doing this module, I was told to let the user enabling the correct options to have SSL, but I'm sure what we should do.
