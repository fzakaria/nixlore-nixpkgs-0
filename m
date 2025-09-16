From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_25.11_=E2=80=93_Release_schedule?=
Date: Tue, 16 Sep 2025 21:00:16 +0000
Message-ID: <443568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443568
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @jopejoe1 and @leona-ya, the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 25.11 ("Xantusia").

We're also happy to work with @getchoo and @pyrox0, who will be the [release editors](https://nixos.github.io/release-wiki/Release-Editors.html) for this NixOS release.

Below you can find the release calendar up to the planned release at the end of November 2025. If something feels unclear to you, don't hesitate to reach out, we appreciate questions, feedback and suggestions. We are here to guide the process and make sure this will be a great release for all of us. You can contact us in the [release management matrix room](https://matrix.to/#/#nixos-release-management:nixos.org).

These dates may still change slightly. The decision on how many staging cycles will happen will be made later. When a step is done, it will be announced under this issue or with a separate GitHub issue or [discourse](https://discourse.nixos.org/) post.

<table>
    <tr>
        <td>Done</td>
        <td>Date</td>
        <td>Branches Affected</td>
        <td>Events</td>
    </tr>
    <tr>
        <td>✅ #444721</td>
        <td>2025-09-20</td>
        <td></td>
        <td>Start discussion about &quot;Feature Freeze &amp; Release Blockers&quot; with ecosystems maintainers</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>
          <s>2025-10-04 00:00 UTC</s>
          2025-10-11 00:00 UTC
        </td>
        <td>All branches</td>
        <td>Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html#list-of-release-critical-packages)</td>
    </tr>
    <tr>
        <td>✅</td>
        <td><s>2025-10-18 00:00 UTC</s>
         2025-10-25 00:00 UTC </td>
        <td>All branches</td>
        <td>Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes</td>
    </tr>
    <tr>
        <td>✅ #457852</td>
        <td><s>2025-10-26</s>
            2025-11-02</td>
        <td>`master`</td>
        <td>Begin Zero Hydra Failures campaign, focus on minimizing regressions in PRs targeting `master`</td>
    </tr>
    <tr>
        <td>✅</td>
        <td> 2025-11-03</td>
        <td>`master`</td>
        <td>Begin first `staging-next` cycle</td>
    </tr>
    <tr>
        <td rowspan="2">✅</td>
        <td rowspan="2">2025-11-14</td>
        <td>`master`</td>
        <td>Wait for first `staging-next` merge into `master`; begin second `staging-next` cycle (optional)</td>
    </tr>
    <tr>
        <td>`staging`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release. Perform staging branchoff</td>
    </tr>
    <tr>
        <td rowspan="5">✅</td>
        <td rowspan="5"><s>2025-11-16</s>
         2024-11-24 / 2025-11-25</td>
        <td>`master`, `release-25.11`</td>
        <td>Perform Branch-off, create release channels, create branchoff tag</td>
    </tr>
    <tr>
        <td>`master`, `release-25.11`</td>
        <td>Fixes need to use the &quot;backport&quot; workflow to arrive in the release</td>
    </tr>
    <tr>
        <td>`master`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td>`release-25.11`</td>
        <td>Prepare for release, finish remaining issues</td>
    </tr>
    <tr>
        <td>`release-25.11`</td>
        <td>Start of beta period</td>
    </tr>
    <tr>
        <td>✅</td>
        <td><s>2025-11-23</s>
         2025-11-30</td>
        <td>`release-25.11`</td>
        <td>**Release!** Marks the end of the Zero Hydra Failures campaign.</td>
    </tr>
    <tr>
        <td></td>
        <td><s>2025-11-30</s>
         2025-12-07</td>
        <td></td>
        <td>Release Retrospective, everyone is invited to give feedback!</td>
    </tr>
</table>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443568
