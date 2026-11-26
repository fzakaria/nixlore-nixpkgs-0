From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, openroad: fix build with swig 4.5
Date: Thu, 26 Nov 2026 20:51:34 +0000
Message-ID: <592185.c7203144867@nixpkgs.nixlore.dev>
In-Reply-To: <592185@nixpkgs.nixlore.dev>
References: <592185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592185#issuecomment-7203144867
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librelane fails only because of `ciel` (`click<8.5,>=8 not satisfied by version 8.5.1`), which is fixed by #592082 (still open). Everything touched by this PR builds.
