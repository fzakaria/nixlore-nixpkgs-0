From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] server-box: fix build error: identifier 'xxx' preceded by whitespace in a literal operator declaration is deprecated
Date: Sat, 11 Oct 2025 21:12:45 +0000
Message-ID: <449770.c3393662237@nixpkgs.nixlore.dev>
In-Reply-To: <449770@nixpkgs.nixlore.dev>
References: <449770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449770#issuecomment-3393662237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please patch out Werror here https://github.com/lollipopkit/flutter_server_box/blob/860c11d4a8e9f86e7a6f1a109aa5dac6e5726c1d/linux/CMakeLists.txt#L44 instead
