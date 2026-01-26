From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scenic-view: use Gradle 8
Date: Mon, 26 Jan 2026 02:29:26 +0000
Message-ID: <482815.c3797657870@nixpkgs.nixlore.dev>
In-Reply-To: <482815@nixpkgs.nixlore.dev>
References: <482815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482815#issuecomment-3797657870
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be an instance of [JDK-8371257](https://bugs.openjdk.org/browse/JDK-8371257)! We'll either need to figure out a patch to send to OpenJFX or upgrade this to openjdk25.
