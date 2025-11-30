From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: 25.09.0 -> 25.09.1
Date: Sun, 30 Nov 2025 04:26:19 +0000
Message-ID: <466293.c3592182746@nixpkgs.nixlore.dev>
In-Reply-To: <466293@nixpkgs.nixlore.dev>
References: <466293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466293#issuecomment-3592182746
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ovn> 1083: checkpatch - line too long                      ok
ovn> 1082: checkpatch - whitespace around operator         ok
ovn> 1081: checkpatch - comments                           ok
ovn> 1084: checkpatch - check misuse APIs                  ok
ovn> 1088: checkpatch - Unicode code                       ok
ovn> 1086: checkpatch - whitespace around cast             ok
ovn> 1085: checkpatch - check egrep / fgrep                ok
ovn> 1080: checkpatch - parenthesized constructs - for     ok
ovn> 1090: checkpatch - subject                            ok
ovn> 1094: unit test -- plugging infrastructure tests      ok
ovn> 1091: checkpatch - hardcoded table numbers            ok
ovn> 1095: ovn-detrace - simple scenario                   skipped (ovn-util.at:2)
ovn> 1089: checkpatch - Fixes tag                          ok
ovn> 1087: checkpatch - malformed tags                     ok
ovn> 1075: ovn-ic -- Backward compatibility of learning routes in the same AZ -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1076: ovn-ic -- Backward compatibility of learning routes in the same AZ -- parallelization=yes -- ovn_monitor_all=no ok
ovn> 1077: checkpatch - sign-offs                          ok
ovn> 1056: interconnection - static multicast -- parallelization=yes -- ovn_monitor_all=no ok
ovn> 1055: interconnection - static multicast -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1057: interconnection - IGMP/MLD multicast -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1092: checkpatch - check and check_uuid               ok
ovn> 1059: interconnection - IGMP/MLD multicast - TS flood -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1058: interconnection - IGMP/MLD multicast -- parallelization=yes -- ovn_monitor_all=no ok
ovn> 1060: interconnection - IGMP/MLD multicast - TS flood -- parallelization=yes -- ovn_monitor_all=no ok
ovn> 1093: ipsec -- basic configuration                    ok
ovn> 1078: checkpatch - parenthesized constructs           ok
ovn> 1073: ovn-ic -- Service Monitor synchronization: mock_test -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1074: ovn-ic -- Service Monitor synchronization: mock_test -- parallelization=yes -- ovn_monitor_all=no ok
ovn> 1053: interconnection -- parallelization=yes -- ovn_monitor_all=yes ok
ovn> 1054: interconnection -- parallelization=yes -- ovn_monitor_all=no ok
┏━ Dependency Graph:
┃ ┌─ ⏵ ovn-25.09.1 (checkPhase) ⏱ 10h53m28s
```

Hmm, yes. I would have strace'd this long before, but forgot I'd left it running and only remembered after I'd killed the build. :/
