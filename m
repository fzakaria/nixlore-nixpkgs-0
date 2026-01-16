From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add resolution option for Linux boot entries
Date: Fri, 16 Jan 2026 05:34:17 +0000
Message-ID: <480458.c3758257919@nixpkgs.nixlore.dev>
In-Reply-To: <480458@nixpkgs.nixlore.dev>
References: <480458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480458#issuecomment-3758257919
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, this sounds great. I'm a little worried about accidental misconfiguration, have you tested whether this boots with an invalid or unsupported resolution? This is a per-entry key that you're configuring globally, a misconfiguration would affect older generations as well. We could configure it per-entry by placing the resolution in the bootspec potentially.

Limine automatically picks a different resolution, if the chosen resolution isn't supported.
What happens with an invalid resolution (ex. "abc") isn't specified in the docs.
