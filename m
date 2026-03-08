From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Sun, 08 Mar 2026 23:44:58 +0000
Message-ID: <496402.c4020283904@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-4020283904
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomodachi94 Hi, I cannot figure out how to make the package work with Darwin. The Gradle daemon is always forked, and the client can't connect to it in the CI.
