From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 145.0.1 -> 145.0.2
Date: Tue, 25 Nov 2025 23:07:02 +0000
Message-ID: <465051.c3577968109@nixpkgs.nixlore.dev>
In-Reply-To: <465051@nixpkgs.nixlore.dev>
References: <465051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465051#issuecomment-3577968109
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generally a bit more than what they say in the release notes, but often negligible.
```
❯ git log FIREFOX_145_0_1_RELEASE..FIREFOX_145_0_2_RELEASE --no-decorate --no-merges
commit d0f4d17d5aefe7ca5aa97afbcafcdc641cbd9f93
Author: Ryan VanderMeulen <rvandermeulen@mozilla.com>
Date:   Mon Nov 24 14:50:48 2025 +0000

    Bug 1992149 - Update Application Services to 145.0.2.  a=pascalc
    
    Differential Revision: https://phabricator.services.mozilla.com/D273830

commit 390af1fef8e46d27f2ad51f03f1ce4ad7527aa52
Author: Emilio Cobos Álvarez <emilio@crisal.io>
Date:   Tue Nov 18 01:31:08 2025 +0100

    Bug 2000679 - Expect an identity matrix rather than singular on test_getCTM. a=pascalc
    
    Differential Revision: https://phabricator.services.mozilla.com/D272970

commit c5e168900581e24d983604429ec3bba1bfe06589
Author: ffxbld <ffxbld@mozilla.com>
Date:   Mon Nov 24 09:28:02 2025 +0000

    No Bug, mozilla-release repo-update remote-settings -  a=pascalc
    
    Differential Revision: https://phabricator.services.mozilla.com/D273771

commit b2496a76a8a7db309ae60e5e17e2cd85098975cc
Author: John Oberhauser <j.git-global@obez.io>
Date:   Sun Nov 23 14:26:18 2025 +0000

    Bug 1996719: Preventing the terms of use bottom sheet from being dismissed by clicking the scim  a=pascalc
    
    Original Revision: https://phabricator.services.mozilla.com/D271289
    
    Differential Revision: https://phabricator.services.mozilla.com/D272950

commit 4a0a11212a2022f8da6fe54fb94943dcab98b9a0
Author: Thomas Wisniewski <twisniewski@mozilla.com>
Date:   Sun Nov 23 13:46:57 2025 +0000

    Bug 1950282 - update our webcompat intervention for f1tv.formula1.com;  a=pascalc DONTBUILD
    
    Differential Revision: https://phabricator.services.mozilla.com/D273478

commit b472f4b984bfec639011fbd4fccf2d030fdfd954
Author: Michael Kaply <345868+mkaply@users.noreply.github.com>
Date:   Sun Nov 23 13:00:59 2025 +0000

    Bug 2000929 - ImportEnterpriseRoots should be truthy.  a=pascalc DONTBUILD
    
    Original Revision: https://phabricator.services.mozilla.com/D273077
    
    Differential Revision: https://phabricator.services.mozilla.com/D273582

commit 9d94f5e36665056d72ce0776a1a58be53c4e137e
Author: Ryan VanderMeulen <rvandermeulen@mozilla.com>
Date:   Thu Nov 20 13:23:03 2025 +0000

    Bug 1995791 - Update AC buildconfig.yml.  a=pascalc
    
    Original Revision: https://phabricator.services.mozilla.com/D269621
    
    Differential Revision: https://phabricator.services.mozilla.com/D273411

commit dfd478b6eab810d1c7017f5af4dfa855a550d934
Author: Pascal Chevrel <pascal@mozilla.com>
Date:   Thu Nov 20 11:49:01 2025 +0100

    Bug 2000238 - Uplift latest l10n-changesets.json from mozilla-beta to mozilla-release for Firefox 145.0.x a=pascalc

commit a6abee7f41807862ab114e466beeb0315f65352c
Author: Mugurell <Mugurell@users.noreply.github.com>
Date:   Thu Nov 20 08:26:26 2025 +0000

    Bug 1994009 - Sanitize the pasted text in the composable toolbar input  a=pascalc
    
    Original Revision: https://phabricator.services.mozilla.com/D270204
    
    (cherry picked from commit fd8a661551ed398326127643e54275adb89710fe)
    
    Differential Revision: https://phabricator.services.mozilla.com/D272937

commit b5ab79c640ad261d15b5b64afe2ac1ec59ab2e13
Author: Mugurell <Mugurell@users.noreply.github.com>
Date:   Thu Nov 20 08:26:26 2025 +0000

    Bug 1994005 - Handle the commit and back buttons for the edit toolbar  a=pascalc
    
    When the user presses "Go" in the toolbar we will navigate to the inline
    autocomplete suggestion if available or the current query.
    Handling the back press in the OS navigation bar is only possible on API33+
    which is already supported in the application through Compose BackHandlers.
    On lower Android versions the framework does not inform that about the gesture
    something that is requested at google in
    https://issuetracker.google.com/issues/241705563.
    
    Original Revision: https://phabricator.services.mozilla.com/D268897
    
    (cherry picked from commit b9f7e1c09e030fbfd28360a0e674fd2d3299e488)
    
    Differential Revision: https://phabricator.services.mozilla.com/D272936

commit c3280354cce7f0240ffbb571b3164db2fa223b5c
Author: Mugurell <Mugurell@users.noreply.github.com>
Date:   Thu Nov 20 08:26:25 2025 +0000

    Bug 1994004 - Show the given hints in the new input composable  a=pascalc
    
    When there is no input query.
    
    Original Revision: https://phabricator.services.mozilla.com/D268896
    
    (cherry picked from commit 07e4f06bf778367c47f61c5e03fef2a57f19e98c)
    
    Differential Revision: https://phabricator.services.mozilla.com/D272935

commit c9df7dd36664a143fd9699c29d040a1bf9d0824b
Author: Mugurell <Mugurell@users.noreply.github.com>
Date:   Thu Nov 20 08:26:25 2025 +0000

    Bug 1994013 - New composable to support entering text in the composable toolbar  a=pascalc
    
    This also allowed to move the complex logic of querying different autocomplete
    providers for the suggestion to show as inline autocompletion logic to
    integrators like Fenix while having the new composable only responsible for how
    to how the received suggestion.
    
    Original Revision: https://phabricator.services.mozilla.com/D268687
    
    Differential Revision: https://phabricator.services.mozilla.com/D272934

commit 9b0476e7a7a3c75ddcc5ab81d71f17bd2cd392f1
Author: James Teh <jteh@mozilla.com>
Date:   Thu Nov 20 08:23:31 2025 +0000

    `EditAction`s always fail because the parent `AutoEditActionDataSetter`
    thinks the editor is not available.
    
    However, the editor can be reinitialized immediately.  Then, the nested
    `EditAction`s should work (note that it does not mean that another user
    input is handled, `AutoEditActionDataSetter` is used by some query
    methods too). Therefore, this patch adds a new `bool` member to store
    whether the editor is initialized again.
    
    I think we could reset `mEditorWasDestroyedDuringHandlingEditAction`,
    but I'm afraid to do that because it forgets the destroyed thing
    completely and some features may need to abort handling something even
    if the editor is restored since the editable nodes are recreated.
    Therefore, this patch adds a new `bool` member for making this change
    safer and anybody can access the details of the state.
    
    Original Revision: https://phabricator.services.mozilla.com/D271559
    
    Differential Revision: https://phabricator.services.mozilla.com/D273149

commit 41b5b77d5075bc0ccb184e74dfb350db664e1cd1
Author: Masayuki Nakano <masayuki@d-toybox.com>
Date:   Wed Nov 19 17:35:10 2025 +0000

    Bug 1824143 - part 1: Log `TextEditor` creation/destruction/focus/blur and when `input` and `beforeinput` events are fired  a=pascalc
    
    It's important to verify that when `TextEditor` is destroyed temporarily
    if the text control frame is reframed by the web app during text input.
    Therefore, this patch adds the logger for the timings of `TextEditor`
    creation, destruction, focus and blur **and** the common `InputEvent`
    dispatcher.
    
    Original Revision: https://phabricator.services.mozilla.com/D271558
    
    Differential Revision: https://phabricator.services.mozilla.com/D273148

commit 0abda5aefe1e3445ebc3a268511a18c9820d4c3f
Author: Julian Descottes <jdescottes@mozilla.com>
Date:   Wed Nov 19 17:32:32 2025 +0000

    Bug 1991020 - [devtools] Isolate copy all as har test frequently failing  a=pascalc DONTBUILD
    
    Original Revision: https://phabricator.services.mozilla.com/D272048
    
    Differential Revision: https://phabricator.services.mozilla.com/D273175

commit 2412b9f68713b2a5347dfa5ef324d5d0779e9ff8
Author: Release Engineering Landoscript <release+landoscript@mozilla.com>
Date:   Tue Nov 18 14:07:50 2025 +0000

    Automatic version bump NO BUG a=release CLOSED TREE DONTBUILD
~
~
~
~
~
    `EditAction`s always fail because the parent `AutoEditActionDataSetter`
    thinks the editor is not available.
    
    However, the editor can be reinitialized immediately.  Then, the nested
    `EditAction`s should work (note that it does not mean that another user
    input is handled, `AutoEditActionDataSetter` is used by some query
    methods too). Therefore, this patch adds a new `bool` member to store
    whether the editor is initialized again.
    
    I think we could reset `mEditorWasDestroyedDuringHandlingEditAction`,
    but I'm afraid to do that because it forgets the destroyed thing
    completely and some features may need to abort handling something even
    if the editor is restored since the editable nodes are recreated.
    Therefore, this patch adds a new `bool` member for making this change
    safer and anybody can access the details of the state.
    
    Original Revision: https://phabricator.services.mozilla.com/D271559
    
    Differential Revision: https://phabricator.services.mozilla.com/D273149

commit 41b5b77d5075bc0ccb184e74dfb350db664e1cd1
Author: Masayuki Nakano <masayuki@d-toybox.com>
Date:   Wed Nov 19 17:35:10 2025 +0000

    Bug 1824143 - part 1: Log `TextEditor` creation/destruction/focus/blur and when `input` and `beforeinput` events are fired  a=pascalc
    
    It's important to verify that when `TextEditor` is destroyed temporarily
    if the text control frame is reframed by the web app during text input.
    Therefore, this patch adds the logger for the timings of `TextEditor`
    creation, destruction, focus and blur **and** the common `InputEvent`
    dispatcher.
    
    Original Revision: https://phabricator.services.mozilla.com/D271558
    
    Differential Revision: https://phabricator.services.mozilla.com/D273148

commit 0abda5aefe1e3445ebc3a268511a18c9820d4c3f
Author: Julian Descottes <jdescottes@mozilla.com>
Date:   Wed Nov 19 17:32:32 2025 +0000

    Bug 1991020 - [devtools] Isolate copy all as har test frequently failing  a=pascalc DONTBUILD
    
    Original Revision: https://phabricator.services.mozilla.com/D272048
    
    Differential Revision: https://phabricator.services.mozilla.com/D273175

commit 2412b9f68713b2a5347dfa5ef324d5d0779e9ff8
Author: Release Engineering Landoscript <release+landoscript@mozilla.com>
Date:   Tue Nov 18 14:07:50 2025 +0000

    Automatic version bump NO BUG a=release CLOSED TREE DONTBUILD
```
