From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: split outputs
Date: Mon, 12 Oct 2026 12:38:47 +0000
Message-ID: <570484.c6124423176@nixpkgs.nixlore.dev>
In-Reply-To: <570484@nixpkgs.nixlore.dev>
References: <570484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570484#issuecomment-6124423176
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant tests don't use `pycec` at all. Source: https://github.com/home-assistant/core/tree/9942caba481e51760915abb788620bf25e492104/tests/components/hdmi_cec. The module is not detected because `pycec` is built against `libcec` which no longer contains the python bindings (they are now only in `libcec` `lib` output).
