From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rsyslog: a configuration-dependent issue in rsyslog's optional imptcp input module can allow an unauthenticated remote peer to crash rsyslogd
Date: Thu, 13 Aug 2026 08:09:29 +0000
Message-ID: <552160.c5277745880@nixpkgs.nixlore.dev>
In-Reply-To: <552160@nixpkgs.nixlore.dev>
References: <552160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552160#issuecomment-5277745880
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding the tracker issue. I’m reopening it because #551128 fixes CVE-2026-61548, while this issue tracks CVE-2026-19654. Upstream lists all scheduled releases through 8.2606.0 as affected by CVE-2026-19654. The fix landed after 8.2606.0 and is planned for 8.2608.0. We will address it in a separate pull request to Master and a Stable backport.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
