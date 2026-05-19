From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 07:42:13 +0000
Message-ID: <521111.c4485508279@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4485508279
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@airone01 

https://github.com/NixOS/nixpkgs/issues/508274 is about the gradle build tool itself

> Is there a tracking issue for Gradle deps source compilation?

You might want to create a new issue or a new pr for the ability to use dependencies built from source in nixpkgs's gradle build system. The current system can only download pre-built dependencies from internet. It does not support jars built from source
