From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver: unable to resume from suspend
Date: Tue, 07 Jul 2026 00:08:06 +0000
Message-ID: <539036.c4898760092@nixpkgs.nixlore.dev>
In-Reply-To: <539036@nixpkgs.nixlore.dev>
References: <539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539036#issuecomment-4898760092
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling powerManagement disables much of the suspend/resume features of the nvidia driver. So that could very well explain the error you're seeing after resume.

Yes, that also fixes the issue.
