From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Tue, 24 Feb 2026 22:13:24 +0000
Message-ID: <492023.c3955034546@nixpkgs.nixlore.dev>
In-Reply-To: <492023@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023#issuecomment-3955034546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment var should be for endusers to overwrite. We should focus on replacing the default (`59`) I think. Except it will be annoying to access the config from there :thinking:
