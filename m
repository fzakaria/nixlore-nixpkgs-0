From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 07:20:58 +0000
Message-ID: <521111.c4485352334@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4485352334
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 sounds about right. I don't know which is best, keeping this PR waiting for all other deps, or gradually add source compilation and editing ant again in a later PR?
I made an attempt at building junit (v5) #496402 for `mysql_jdbc`, but I've had trouble with Darwin.
In general I'm down to help implement source compilation of all the Gradle deps one by one, I've got time. ~~Is there a tracking issue for Gradle deps source compilation?~~

Edit: Yes, you made one #508274
