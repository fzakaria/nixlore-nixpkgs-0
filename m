From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Tue, 12 Aug 2025 22:01:19 +0000
Message-ID: <426616.c3181166040@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3181166040
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of such a change. I don't think we are missing much of getting rid of these evaluation guard rails in practice.
I would rather not have them than keeping unmaintained (very old) lower bounds on the minimal supported python version.

Let's wait for a definitive answer from the official nixpkgs python maintainers.
