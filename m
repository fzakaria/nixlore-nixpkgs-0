From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland-wayland: init at 0.1.0
Date: Wed, 01 Oct 2025 18:20:25 +0000
Message-ID: <447349.c3357570915@nixpkgs.nixlore.dev>
In-Reply-To: <447349@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349#issuecomment-3357570915
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Geoclue is interacted with using dbus, so that's a runtime dependency.
>
> Runtime dependencies are also dependencies that are commenly specified in nix packages.

It's not a runtime dependency (in the context of packaging), but rather an optional runtime _service_.

The next natural step would be to wire this up as a service, which would take care of enabling the geolocation service. That's where the service dependency is declared. To make the service, you first need to package the tool.

_Disclaimer: I work for Cachix. This is a personal opinion. I have nothing to do with this software._
