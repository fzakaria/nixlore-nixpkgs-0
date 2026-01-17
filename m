From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Sat, 17 Jan 2026 06:40:09 +0000
Message-ID: <480915.c3762800031@nixpkgs.nixlore.dev>
In-Reply-To: <480915@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#issuecomment-3762800031
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was because a script wanted to run.  It was hardcoded to download from a mirror that has been down for months.  I updated it to use the official download link from godotengine.org.
