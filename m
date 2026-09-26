From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.libplasma
Date: Sat, 26 Sep 2026 08:46:57 +0000
Message-ID: <458839.c5844715787@nixpkgs.nixlore.dev>
In-Reply-To: <458839@nixpkgs.nixlore.dev>
References: <458839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458839#issuecomment-5844715787
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff is now in `build/src/declarativeimports/plasmaextracomponents/.rcc/qmlcache/plasmaextracomponentsplugin_qml_BasicPlasmoidHeading_qml.cpp`:
```diff
1696,1801c1696
< { 0, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType::fromType<bool>();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // expression for visible at line 35, column 5
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_0, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_0 = nullptr;
< bool v2_12;
< bool v2_14;
< int v2_10;
< int v2_2;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< while (!aotContext->loadAttachedLookup(0, aotContext->qmlScopeObject, &s.v2_0)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< aotContext->initLoadAttachedLookup(0, QQmlPrivate::AOTCompiledContext::InvalidStringId, aotContext->qmlScopeObject);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<bool *>(argv[0]) = bool();
< }
< return;
< }
< }
< {
< }
< // generate_GetLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(4);
< #endif
< while (!aotContext->getObjectLookup(1, s.v2_0, &s.v2_2)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(4);
< #endif
< aotContext->initGetObjectLookup(1, s.v2_0);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<bool *>(argv[0]) = bool();
< }
< return;
< }
< }
< {
< }
< // generate_StoreReg
< {
< }
< {
< }
< {
< }
< // generate_GetLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(12);
< #endif
< while (!aotContext->getEnumLookup(4, &s.v2_10)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(12);
< #endif
< aotContext->initGetEnumLookup(4, []() { static const auto t = QMetaType::fromName("Plasma::Types*"); return t; }().metaObject(), "ContainmentDisplayHint", "ContainmentDrawsPlasmoidHeading");
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<bool *>(argv[0]) = bool();
< }
< return;
< }
< }
< {
< }
< // generate_BitAnd
< s.v2_12 = bool((s.v2_2 & s.v2_10));
< {
< }
< // generate_UNot
< s.v2_14 = !s.v2_12;
< {
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<bool *>(argv[0]) = s.v2_14;
< }
< return;
< }
<  },{ 1, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
---
> { 1, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
1907,1974d1801
<  },{ 3, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType::fromType<QString>();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // expression for text at line 43, column 13
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_0, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_0 = nullptr;
< QString v2_2;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< while (!aotContext->loadAttachedLookup(9, aotContext->qmlScopeObject, &s.v2_0)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< aotContext->initLoadAttachedLookup(9, QQmlPrivate::AOTCompiledContext::InvalidStringId, aotContext->qmlScopeObject);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<QString *>(argv[0]) = QString();
< }
< return;
< }
< }
< {
< }
< // generate_GetLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(4);
< #endif
< while (!aotContext->getObjectLookup(10, s.v2_0, &s.v2_2)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(4);
< #endif
< aotContext->initGetObjectLookup(10, s.v2_0);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<QString *>(argv[0]) = QString();
< }
< return;
< }
< }
< {
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<QString *>(argv[0]) = std::move(s.v2_2);
< }
< return;
< }
2653,2739d2479
<  },{ 27, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // fetchInternalAction at line 113, column 13
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_0, markStack);
<     aotContext->mark(v2_8, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_0 = nullptr;
< QObject *v2_8 = nullptr;
< QString v2_4;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< while (!aotContext->loadAttachedLookup(72, aotContext->qmlScopeObject, &s.v2_0)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< aotContext->initLoadAttachedLookup(72, QQmlPrivate::AOTCompiledContext::InvalidStringId, aotContext->qmlScopeObject);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< return;
< }
< }
< {
< }
< // generate_StoreReg
< {
< }
< // generate_LoadRuntimeString
< s.v2_4 = QStringLiteral("configure");
< {
< }
< // generate_StoreReg
< {
< }
< // generate_CallPropertyLookup
< {
< QObject * callResult;
< const auto doCall = [&]() {
<     void *args[] = {&callResult, &s.v2_4};
<     return aotContext->callObjectPropertyLookup(73, s.v2_0, args, 1);
< };
< const auto doInit = [&]() {
<     aotContext->initCallObjectPropertyLookup(73, s.v2_0, 39);
< };
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(13);
< #endif
< while (!doCall()) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(13);
< #endif
< doInit();
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< return;
< }
< }
< s.v2_8 = std::move(callResult);
< aotContext->setImplicitDestructible(s.v2_8);
< }
< {
< }
< // generate_StoreNameSloppy
< aotContext->storeNameSloppy(92, &s.v2_8, []() { static const auto t = QMetaType::fromName("QAction*"); return t; }());
< {
< }
< {
< }
< // generate_Ret
< return;
< }
2975,3022d2714
< }
< return;
< }
<  },{ 32, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType::fromType<QObject *>();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // expression for target at line 118, column 17
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_0, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_0 = nullptr;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< while (!aotContext->loadAttachedLookup(83, aotContext->qmlScopeObject, &s.v2_0)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< aotContext->initLoadAttachedLookup(83, QQmlPrivate::AOTCompiledContext::InvalidStringId, aotContext->qmlScopeObject);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<QObject * *>(argv[0]) = nullptr;
< }
< return;
< }
< }
< {
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<QObject * *>(argv[0]) = s.v2_0;
```
in short:
* visible at line 35, column 5
* text at line 43, column 13
* fetchInternalAction at line 113, column 13
* target at line 118, column 17
