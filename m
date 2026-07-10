From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Fri, 10 Jul 2026 06:50:56 +0000
Message-ID: <521117.c4932760127@nixpkgs.nixlore.dev>
In-Reply-To: <521117@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#issuecomment-4932760127
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any specific action you took when the crash happened? 

Nothing stange really, just `mailspring & disown`, browse some emails, send it to the background, and later on it starts leaking memory. I've tried removing the app's data, and still happens.

For now I'll attribute it to something wrong with my setup, unless somebody else reports the same problem...
