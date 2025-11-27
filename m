From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-keyboard: broken KCM
Date: Thu, 27 Nov 2025 20:18:51 +0000
Message-ID: <465720.c3587186800@nixpkgs.nixlore.dev>
In-Reply-To: <465720@nixpkgs.nixlore.dev>
References: <465720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465720#issuecomment-3587186800
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to also install `qtvirtualkeyboard`. Unfortunately we don't have a good way to deal with QML dependencies within applications like this currently. In the future, it will be enabled by default with the Plasma module, so most setups will Just Work(tm).
