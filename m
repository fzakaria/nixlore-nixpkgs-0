From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Thu, 13 Nov 2025 00:18:12 +0000
Message-ID: <451760.c3524472088@nixpkgs.nixlore.dev>
In-Reply-To: <451760@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#issuecomment-3524472088
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what this actually fixes, because esp-idf builds are broken in platformio AFAIUI.

This fixes one of the errors in #442676: `ModuleNotFoundError: No module named 'kconfiglib.core'; 'kconfiglib' is not a package`
