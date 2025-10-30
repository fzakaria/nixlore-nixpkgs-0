From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gerrit: Enable RemoveIPC hardening in service config
Date: Thu, 30 Oct 2025 11:16:49 +0000
Message-ID: <449210.c3467461486@nixpkgs.nixlore.dev>
In-Reply-To: <449210@nixpkgs.nixlore.dev>
References: <449210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449210#issuecomment-3467461486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli yes we had some discussions long ago about this - there was probably some agreement that redundancy here isn't ideal

not specific to `gerrit` but other software can require loosening the hardening applied under some circumstances... adding redundant hardening options makes that more difficult for the user

> The intention is just to document that it's enabled. Should I rephrase the description?

i guess what this boils down to saying is "personally at one point i didn't understand this well enough and now i do so i want to share this understanding with everyone else" which is an admirable goal... but if we extend that to every time someone doesn't understand something it doesn't scale - nixos users who administer servers absolutely require this sort of `systemd` knowledge so maybe the `gerrit` package isn't the best place to have it

@felixsinger i am not aware of a nixos focused resource which explains the most common used features of `systemd` in nixos... maybe this is something you would be interested in working on? i bet it would be useful to a number of people... does that sound like a reasonable alternative to this PR?
