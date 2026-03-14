From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.10.30 -> 0.12.4
Date: Sat, 14 Mar 2026 22:54:39 +0000
Message-ID: <496103.c4061605619@nixpkgs.nixlore.dev>
In-Reply-To: <496103@nixpkgs.nixlore.dev>
References: <496103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496103#issuecomment-4061605619
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd definitely need to be careful about which updates make it into 25.11, as the app's latest major releases haven't been too stable. Both 0.11.0 and 0.12.0 had been rolled back due to oversights that hadn't been identified during testing. The Flathub package is a good indicator as to whether a version is "stable", as the developers aren't updating it until all identified bugs are ironed out.
